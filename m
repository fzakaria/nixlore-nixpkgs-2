From: "elesiuta" <elesiuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Sun, 12 Mar 2023 04:36:41 +0000
Message-ID: <220761.c1465090647@nixpkgs.nixlore.dev>
In-Reply-To: <220761@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#issuecomment-1465090647
X-GitHub-Login: elesiuta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency python3Packages.dash is currently failing to build (https://github.com/NixOS/nixpkgs/issues/220784), but picosnitch is able to build without dash and have everything else work. I also tested picosnitch on 22.11 and everything builds and works, including dash.
