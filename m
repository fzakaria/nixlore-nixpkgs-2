From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atlauncher: 3.4.42.0 -> 3.4.43.0, fix darwin build
Date: Sun, 13 Dec 2026 20:09:02 +0000
Message-ID: <595266.c7679485056@nixpkgs.nixlore.dev>
In-Reply-To: <595266@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#issuecomment-7679485056
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213200902.t3Xjqe6XXFsK9VjUnw8I4KzJSirnSTtx7KjwoYlFEdA@z>

I built 3.4.42.0 and 3.4.43.0 on linux and darwin to check if this is platform specific or introduced in the latest update: all of them have that 403 on the logs.

Seems to be unrelated to this PR changes, see https://github.com/ATLauncher/ATLauncher/issues/742 https://github.com/ATLauncher/ATLauncher/issues/745 and the most relevant is https://github.com/NixOS/nixpkgs/issues/536972

I'd like to try to fix that, I will further investigate however it seems the only real fix is upstream. But this PR should be fine as-is, we just hit the same problem on both platforms now. :P
