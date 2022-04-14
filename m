From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf3: Add support for SCTP
Date: Thu, 14 Apr 2022 03:18:35 +0000
Message-ID: <168536.c1098668678@nixpkgs.nixlore.dev>
In-Reply-To: <168536@nixpkgs.nixlore.dev>
References: <168536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168536#issuecomment-1098668678
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke it on darwin  as lksctp-tools is linux only: https://github.com/NixOS/nixpkgs/pull/168577
