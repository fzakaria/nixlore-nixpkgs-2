From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Wed, 08 Feb 2023 16:33:20 +0000
Message-ID: <215316.c1422906062@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1422906062
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fragments` (even after updating to 2.1) seems incompatible with this release of transmission:
```
 ERROR transmission_client::client > Unable to parse json: invalid type: boolean `true`, expected i32 at line 1 column 6015
```
cc @emilytrau
