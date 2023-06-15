From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tart: init at 1.6.0
Date: Thu, 15 Jun 2023 13:31:57 +0000
Message-ID: <237895.rc1231023051@nixpkgs.nixlore.dev>
In-Reply-To: <237895.patch.f8eadce2780e@nixpkgs.nixlore.dev>
References: <237895@nixpkgs.nixlore.dev> <237895.patch.f8eadce2780e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237895#discussion_r1231023051
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -615,6 +615,12 @@ in mkLicense lset) ({
>      free = true;
>    };
>  
> +  fairsource09 = {

```suggestion
  fairsource-v09 = {
```

> **What does the license name (“Fair Source 25,” “Fair Source 50,” etc.) mean?**
> ... The “25” (or other number) in the name indicates the Use Limitation ...

I know the standard in this file is to not have a `v` or a separation for versioning but because of the seat model I think it's important to specify

Other candidates could be just `fairsource` or `fairsourceNv09` or `fairsource09_N` :shrug:
