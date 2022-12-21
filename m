From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent Firefox crashes: error marshalling arguments for activate (signature so): null value passed for arg 1
Date: Wed, 21 Dec 2022 16:40:22 +0000
Message-ID: <207121.c1361648374@nixpkgs.nixlore.dev>
In-Reply-To: <207121@nixpkgs.nixlore.dev>
References: <207121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207121#issuecomment-1361648374
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this affect `firefox` or `firefox-bin`? I see `109.0b4` in the crash-stats and we only have binary packages for that version.

Apparenly both. https://crash-stats.mozilla.org/signature/?product=Firefox&signature=libwayland-client.so.0%400xb989&date=%3E%3D2022-12-14T16%3A37%3A00.000Z&date=%3C2022-12-21T16%3A37%3A00.000Z&_columns=date&_columns=product&_columns=version&_columns=build_id&_columns=platform&_columns=reason&_columns=address&_columns=install_time&_columns=startup_crash&_columns=distribution_id&_sort=-date&page=1
