From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Thu, 03 Dec 2020 15:33:33 +0000
Message-ID: <105796.c738082379@nixpkgs.nixlore.dev>
In-Reply-To: <105796@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#issuecomment-738082379
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed both. I introduced a new flag called `enforceExtraExtensions` to have old addons deleted when the extraExtension is changed from having addons to having an empty list. I changed the documentation accordingly
