From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat: NoSQL Workbench for DynamoDB
Date: Tue, 25 Jan 2022 12:59:17 +0000
Message-ID: <154802.rc791685863@nixpkgs.nixlore.dev>
In-Reply-To: <154802.rc791680121@nixpkgs.nixlore.dev>
References: <154802@nixpkgs.nixlore.dev> <154802.rc791680121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154802#discussion_r791685863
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

Makes sense that it's nice to provide the license.

One thing we could do would be to inline the license definition:

```
license = {
  fullName = "NoSQL Workbench License Agreement";
  description = "...";
  free = false;
};
```

I think this would be a new pattern, but might get us the best of both worlds?
