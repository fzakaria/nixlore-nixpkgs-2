From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dash-table: 4.11.3 -> 4.12.0
Date: Fri, 13 Aug 2021 21:40:14 +0000
Message-ID: <133752.c898733747@nixpkgs.nixlore.dev>
In-Reply-To: <133752@nixpkgs.nixlore.dev>
References: <133752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133752#issuecomment-898733747
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either need to relax some dependencies on `dash` or do a parallel bump:

```
builder for '/nix/store/173vw26lyhxxr777ggyr6d26p1j8wbbm-python3.9-dash-1.20.0.drv' failed with exit code 1; last 10 log lines:
  Processing ./dash-1.20.0-py3-none-any.whl
  Requirement already satisfied: plotly in /nix/store/5y2d9nbd7dly0j792dbfaww7fcln0wjj-python3.9-plotly-4.14.3/lib/python3.9/site-packages (from dash==1.20.0) (4.14.3)
  Requirement already satisfied: Flask>=1.0.4 in /nix/store/7c9idz78gfaai1qjj3fddilpdq5cnxns-python3.9-Flask-2.0.1/lib/python3.9/site-packages (from dash==1.20.0) (2.0.1)
  Requirement already satisfied: dash-html-components==1.1.3 in /nix/store/qra2xklr1cs0bp6rg1wk31i6ydyxhpnk-python3.9-dash_html_components-1.1.3/lib/python3.9/site-packages (from dash==1.20.0) (1.1.3)
  Requirement already satisfied: dash-renderer==1.9.1 in /nix/store/860w435m4v7k0llsdmmshdbpf5f888b3-python3.9-dash_renderer-1.9.1/lib/python3.9/site-packages (from dash==1.20.0) (1.9.1)
  Requirement already satisfied: dash-core-components==1.16.0 in /nix/store/d6abfwqdab5vhxw60larfikrbvmsd6cf-python3.9-dash_core_components-1.16.0/lib/python3.9/site-packages (from dash==1.20.0) (1.16.0)
  Requirement already satisfied: flask-compress in /nix/store/91w37k6awfp7xi5vv712w310p9l0rzm1-python3.9-Flask-Compress-1.10.1/lib/python3.9/site-packages (from dash==1.20.0) (1.10.1)
  Requirement already satisfied: future in /nix/store/2drx7fvajvnid3ai906ynn2fj4svwmaj-python3.9-future-0.18.2/lib/python3.9/site-packages (from dash==1.20.0) (0.18.2)
  ERROR: Could not find a version that satisfies the requirement dash-table==4.11.3 (from dash) (from versions: none)
  ERROR: No matching distribution found for dash-table==4.11.3
```
