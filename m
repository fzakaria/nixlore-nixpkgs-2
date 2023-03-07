From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed TimescaleDB License Information
Date: Tue, 07 Mar 2023 02:57:13 +0000
Message-ID: <219826.rc1127289589@nixpkgs.nixlore.dev>
In-Reply-To: <219826.patch.4f7f469c8257@nixpkgs.nixlore.dev>
References: <219826@nixpkgs.nixlore.dev> <219826.patch.4f7f469c8257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219826#discussion_r1127289589
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -903,6 +903,12 @@ in mkLicense lset) ({
>      url = "https://github.com/thestk/stk/blob/master/LICENSE";
>    };
>  
> +  tsl = {
> +    shortName = "TSL";
> +    fullName = "Timescale License Agreegment";
> +    url = "https://github.com/timescale/timescaledb/blob/main/tsl/LICENSE-TIMESCALE";
> +  };

```suggestion
    url = "https://github.com/timescale/timescaledb/blob/main/tsl/LICENSE-TIMESCALE";
    unfree = true;
  };
```
