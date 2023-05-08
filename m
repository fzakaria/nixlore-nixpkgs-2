From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 1.38.1 -> 1.39.0
Date: Mon, 08 May 2023 17:07:07 +0000
Message-ID: <230731.c1538736879@nixpkgs.nixlore.dev>
In-Reply-To: <230731@nixpkgs.nixlore.dev>
References: <230731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230731#issuecomment-1538736879
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our `ExecStartPost=/nix/store/gj0gvq18s9axc4wa8fgh18hh9mnx0d1p-wait-for-netdata-up` is really bad, I have a large Netdata instance and it takes time to read all the metrics ondisk and convert them, much more than 60 seconds.

I will fix this in this PR.
