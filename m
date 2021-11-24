From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Wed, 24 Nov 2021 15:21:18 +0000
Message-ID: <141856.c977977187@nixpkgs.nixlore.dev>
In-Reply-To: <141856@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#issuecomment-977977187
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IvarWithoutBones Is the " UNLICENSED means unfree" specification also apply to buildDotNetModule ?

As far as I know, no. https://nuget.org only accepts licenses approved by the FSF, and we don't fetch dependencies from any other place.
