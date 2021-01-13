From: "SrTobi" <SrTobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement GRUB_SAVEDEFAULT and GRUB_DEFAULT=saved options
Date: Wed, 13 Jan 2021 18:23:16 +0000
Message-ID: <108206.c759632632@nixpkgs.nixlore.dev>
In-Reply-To: <108206@nixpkgs.nixlore.dev>
References: <108206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108206#issuecomment-759632632
X-GitHub-Login: SrTobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frogamic I made a PR here: #109302; if you want to have a look.
With this you can activate the safedefault behavior by setting `boot.loader.grub.default = "saved"`.
