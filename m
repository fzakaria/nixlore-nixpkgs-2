From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Jekyll site due to Nokogiri failures
Date: Tue, 30 Aug 2022 13:07:59 +0000
Message-ID: <185841.c1231643982@nixpkgs.nixlore.dev>
In-Reply-To: <185841@nixpkgs.nixlore.dev>
References: <185841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185841#issuecomment-1231643982
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary solution, try replacing `nokogiri`'s hash in `gemset.nix` with ` sha256-ecJ5KYsvIv1Odg9JmQx5MENrrBsc/v97rP8ZLzDt6jw=` and re-running?
