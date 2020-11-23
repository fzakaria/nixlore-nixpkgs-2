From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py-spy: init at 0.3.3
Date: Mon, 23 Nov 2020 18:53:19 +0000
Message-ID: <104695.rc528925219@nixpkgs.nixlore.dev>
In-Reply-To: <104695.patch.28039d8f5639@nixpkgs.nixlore.dev>
References: <104695@nixpkgs.nixlore.dev> <104695.patch.28039d8f5639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104695#discussion_r528925219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/py-spy/default.nix b/pkgs/development/tools/py-spy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doCheck = false;
> +
> +  cargoSha256 = "0hrzmpwd2k4l8gjbry8ddrkv9q9qh8ag096md4q0fyn5bgnxhkah";
> +
> +  meta = with stdenv.lib; {
> +    description = "Sampling profiler for Python programs";
> +    license = licenses.mit;
> +    maintainers = maintainers.lnl7;

```suggestion
    maintainers = with maintainers; [ lnl7 ];
```

I think this causes the following on my end:

![image](https://user-images.githubusercontent.com/7258858/100002966-a978b700-2dc5-11eb-9d35-000a80b36a14.png)
