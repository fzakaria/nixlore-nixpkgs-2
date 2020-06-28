From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fbprophet
Date: Sun, 28 Jun 2020 04:49:29 +0000
Message-ID: <91701.rc446599894@nixpkgs.nixlore.dev>
In-Reply-To: <91701.patch.d29d5a5643c7@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev> <91701.patch.d29d5a5643c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701#discussion_r446599894
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/LunarCalendar/default.nix b/pkgs/development/python-modules/LunarCalendar/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [ python-dateutil ephem pytz ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/wolfhong/LunarCalendar";
> +    description = "LunarCalendar is a Lunar-Solar Converter, containing a number of lunar and solar festivals in China.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bletham seanjtaylor ];

is this right?
```suggestion
    maintainers = with maintainers; [ bletham seanjtaylor ];
```
