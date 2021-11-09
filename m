From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloop: 1.4.9 -> 1.4.11
Date: Tue, 09 Nov 2021 15:56:49 +0000
Message-ID: <144673.c964286230@nixpkgs.nixlore.dev>
In-Reply-To: <144673@nixpkgs.nixlore.dev>
References: <144673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144673#issuecomment-964286230
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to avoid relying on the provided wrapper. This allows us to stop doing weird stuff with sed, and also makes the intermediate derivation valid on 2.4, as it no longer refers to itself.

Please review :)
