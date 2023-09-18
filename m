From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: 0.5.0 -> 0.5.1
Date: Mon, 18 Sep 2023 14:42:13 +0000
Message-ID: <255894.c1723585729@nixpkgs.nixlore.dev>
In-Reply-To: <255894@nixpkgs.nixlore.dev>
References: <255894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255894#issuecomment-1723585729
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I mean automated tests, I think adding a comment above line 20:
```
  doCheck = false;
```
saying that there aren't any would be nice other then that this update should be good to go.
