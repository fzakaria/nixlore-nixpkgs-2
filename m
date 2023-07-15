From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: Set ZERO_AR_DATE and re-enable LC_UUID on Darwin
Date: Sat, 15 Jul 2023 18:33:09 +0000
Message-ID: <188347.c1636851835@nixpkgs.nixlore.dev>
In-Reply-To: <188347@nixpkgs.nixlore.dev>
References: <188347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188347#issuecomment-1636851835
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready for review and testing already. To reduce the blast radius, we could gate the removal of `-no_uuid` behind a environment variable so users can opt into it themselves.
