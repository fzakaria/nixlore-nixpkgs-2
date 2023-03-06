From: "noctarius" <noctarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed TimescaleDB License Information
Date: Mon, 06 Mar 2023 12:11:24 +0000
Message-ID: <219826.c1456021978@nixpkgs.nixlore.dev>
In-Reply-To: <219826@nixpkgs.nixlore.dev>
References: <219826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219826#issuecomment-1456021978
X-GitHub-Login: noctarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if the existing package should be fixed to only provide the Apache licensed components and a new TSL package should be provided (with full features) or the way I did it now. I thought it's more important to provide all the features that were provided beforehand, but this implies a license change on upgrades.

Happy to flip the style.
