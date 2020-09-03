From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cordless: init at 2020-08-30
Date: Thu, 03 Sep 2020 00:31:04 +0000
Message-ID: <96940.rc482616462@nixpkgs.nixlore.dev>
In-Reply-To: <96940.rc482509251@nixpkgs.nixlore.dev>
References: <96940@nixpkgs.nixlore.dev> <96940.rc482509251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96940#discussion_r482616462
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cordless/default.nix b/pkgs/applications/networking/instant-messengers/cordless/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "Bios-Marcel";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-CwOI7Ah4+sxD9We+Va5a6jYat5mjOeBk2EsOfwskz6k=";
> +  };
> +
> +  subPackages = [ "." ];
> +

It's not the default.

With:
```
$  lsta ./result/
./result
└── bin
   └── cordless
```
Without:
```

$  lsta ./result/
./result
└── bin
   ├── box
   ├── button
   ├── checkbox
   ├── cordless
   ├── dropdown
   ├── flex
   ├── form
   ├── frame
   ├── grid
   ├── inputfield
   ├── inputfield-paste
   ├── keyevents
   ├── layout
   ├── list
   ├── modal
   ├── overflowindicators
   ├── pages
   ├── presentation
   ├── primitive
   ├── table
   ├── textview
   ├── theme
   ├── treeview
   └── unicode
```
