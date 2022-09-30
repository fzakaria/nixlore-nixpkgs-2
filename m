From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: add libbpf_1 for libbpf 1.0.1
Date: Fri, 30 Sep 2022 04:25:02 +0000
Message-ID: <193591.c1263087095@nixpkgs.nixlore.dev>
In-Reply-To: <193591@nixpkgs.nixlore.dev>
References: <193591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193591#issuecomment-1263087095
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot `suricata`.  I updated my comment around these deps: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1227122103
but I didn't check if some package added libbpf dependency in the meantime.

I can think of a minor down-side for switching the default: closure size.  You'll typically have version 0.x in closure/system already due to systemd.  It doesn't help that vast majority of size is useless during runtime right now.  I might look into that TODO at some point.  But of course, even the current 1.8 MiB will be considered tiny by many people.
