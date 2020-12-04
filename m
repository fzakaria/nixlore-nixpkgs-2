From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Fri, 04 Dec 2020 12:05:48 +0000
Message-ID: <105796.c738748071@nixpkgs.nixlore.dev>
In-Reply-To: <105796@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#issuecomment-738748071
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM

I changed the flag `enforceExtraExtensions` to `enableExtraExtensions` because documenting and explaining which edge case it covers is too complicated. Hiding this complexity away behind an `enableExtraExtensions` which only allows nixExtensions when enabled and not when the extraExtension list is non empty was the reason behind my change.
