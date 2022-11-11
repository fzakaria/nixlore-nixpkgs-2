From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 28.0.3 -> 28.1.2, plugins fixes
Date: Fri, 11 Nov 2022 14:30:05 +0000
Message-ID: <200639.c1311764266@nixpkgs.nixlore.dev>
In-Reply-To: <200639@nixpkgs.nixlore.dev>
References: <200639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200639#issuecomment-1311764266
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, at the very least [the obs-websocket plugin removal](https://github.com/NixOS/nixpkgs/pull/194578/files#diff-699f7b58cd66d5220fb4c43e702699c940aa02089d1183a50cfc60c7faeb6e12R31) is a breaking change for anyone referencing it in 22.05. Easily remedied, but breaks working configs. It broke mine.

Fair point. I've removed `obs-studio27` and added a changelog entry. Thanks.
