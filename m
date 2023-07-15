From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: Set ZERO_AR_DATE and re-enable LC_UUID on Darwin
Date: Sat, 15 Jul 2023 17:19:46 +0000
Message-ID: <188347.c1636831217@nixpkgs.nixlore.dev>
In-Reply-To: <188347@nixpkgs.nixlore.dev>
References: <188347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188347#issuecomment-1636831217
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While Darwin will be using `llvm-ar` by default  once the stdenv rework lands in master (which zeroes out dates, uids, and gids by default), it would still be great if this could be merged to improve the debugging experience on Darwin. Is there anything else this needs to be made ready for review?
