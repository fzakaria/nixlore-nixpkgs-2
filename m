From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat: NoSQL Workbench for DynamoDB
Date: Tue, 25 Jan 2022 12:52:02 +0000
Message-ID: <154802.rc791680121@nixpkgs.nixlore.dev>
In-Reply-To: <154802.patch.667f75ee1c9a@nixpkgs.nixlore.dev>
References: <154802@nixpkgs.nixlore.dev> <154802.patch.667f75ee1c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154802#discussion_r791680121
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -618,6 +618,12 @@ in mkLicense lset) ({
>      fullName  = "University of Illinois/NCSA Open Source License";
>    };
>  
> +  nosql-workbench = {

If this is a license specifically for this one piece of software, I think maybe it would be better to just use licenses.unfree? I'd worry about licenses.nix getting huge if it includes every single-use proprietary license.

But I don't feel too strongly so if there's something that makes it convenient to have the license more explicit that's fine. :)
