From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Thu, 09 Feb 2023 06:14:42 +0000
Message-ID: <215316.c1423693126@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1423693126
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [Building-Transmission](https://github.com/transmission/transmission/blob/main/docs/Building-Transmission.md), I think we can use `fetchSubmodules` to fetch third-party dependencies so that we don't need to keep track of them in Nixpkgs.
