From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deploying nixos-unstable from 9a6aabc4 -> 937a9d1e breaks GLIBC on activation, requiring reboot
Date: Tue, 02 May 2023 07:25:27 +0000
Message-ID: <228899.c1531006765@nixpkgs.nixlore.dev>
In-Reply-To: <228899@nixpkgs.nixlore.dev>
References: <228899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228899#issuecomment-1531006765
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, our docs for the option says
>  **Warning**
>  Selecting an alternative allocator (i.e., anything other than libc) may result in instability, data loss, and/or service failure.
