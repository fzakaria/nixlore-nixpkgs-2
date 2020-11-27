From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix cross
Date: Fri, 27 Nov 2020 02:46:37 +0000
Message-ID: <105103.c734582339@nixpkgs.nixlore.dev>
In-Reply-To: <105103@nixpkgs.nixlore.dev>
References: <105103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105103#issuecomment-734582339
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See `nm` being mentioned in the `postPatch`? I think the issue is that it's not doing anything anymore. We should probably convert this from a sed to a patch so we'll catch this in the future.
