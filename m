From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat: NoSQL Workbench for DynamoDB
Date: Tue, 25 Jan 2022 12:52:59 +0000
Message-ID: <154802.rc791680894@nixpkgs.nixlore.dev>
In-Reply-To: <154802.rc791680121@nixpkgs.nixlore.dev>
References: <154802@nixpkgs.nixlore.dev> <154802.rc791680121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154802#discussion_r791680894
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -618,6 +618,12 @@ in mkLicense lset) ({
>      fullName  = "University of Illinois/NCSA Open Source License";
>    };
>  
> +  nosql-workbench = {

Fair enough. I didn't know the best way to handle it. Yeah, it's a license specifically for this one piece of software.

I can roll it back, I just figured that as long as an explicit license agreement was available then it would be best to provide it.
