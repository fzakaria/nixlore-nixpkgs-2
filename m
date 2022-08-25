From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.8.1 -> 1.0.0
Date: Thu, 25 Aug 2022 11:33:36 +0000
Message-ID: <187978.c1227139108@nixpkgs.nixlore.dev>
In-Reply-To: <187978@nixpkgs.nixlore.dev>
References: <187978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1227139108
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bcc -> ah, that'd be why upstream released 0.25.0 probably... unfortunately that breaks bpftrace in turn; this hasn't been fixed upstream and I'll get around to it eventually but I didn't go as far as to check libbpf 1.0...
- pahole -> I'll have a look
