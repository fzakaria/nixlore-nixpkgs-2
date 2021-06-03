From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some firmware packages timestamped with 1980 in iso_minimal
Date: Thu, 03 Jun 2021 13:22:15 +0000
Message-ID: <125380.c853864776@nixpkgs.nixlore.dev>
In-Reply-To: <125380@nixpkgs.nixlore.dev>
References: <125380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125380#issuecomment-853864776
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner spotted 1980 happens to be the default SOURCE_DATE_EPOCH in stdenv since bc4927a5263aef5f418e81dc97c23bbf57f23d81 - though that doesn't explain yet how it's ending up as the modified date on those files.
