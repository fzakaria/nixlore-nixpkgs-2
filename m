From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Tue, 02 Feb 2021 07:50:36 +0000
Message-ID: <111616.c771440563@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-771440563
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be 2.27.  Generally, I think updating tools like glibc or gcc very soon after its release often needs relatively lots of work (I'd probably prefer the patch approach #110570 for now).

Similarly, it would be nice if we could avoid updating the bootstrap tools often; I think I mostly described it [around here](https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-582351637), but IIRC there were a few other less common platforms that also needed change, so altogether it would again cause quite some work.
