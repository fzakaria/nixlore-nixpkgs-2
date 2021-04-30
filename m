From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Fri, 30 Apr 2021 22:53:36 +0000
Message-ID: <120965.c830443030@nixpkgs.nixlore.dev>
In-Reply-To: <120965@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#issuecomment-830443030
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I solved it, environment.noXlibs. (profiles/docker-profile imports profiles/minimal)

Seems it causes a full rebuild of most things for very little benefit. Anything against disabling that option in lxd?
