From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 12 Apr 2023 19:24:15 +0000
Message-ID: <225513.c1505806162@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1505806162
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry indeed installing works, but precompilation and using fails for me.
I tried with a system julia without 'ExcelFiles' which I installed in a local project.
Precompilation fails and using it leads to another error `ERROR: LOAD_PATH entries cannot contain ':'`.
I'll try to debug some more tomorrow if you have no immediate idea what the problem might be.

EDIT: Are you sure having JULIA_PROJECT as a ":" separated list is supported if not it might be better to have set-default instead of suffix.
