From: "peppy" <peppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package removal request
Date: Thu, 05 Aug 2021 02:13:06 +0000
Message-ID: <132610.c893109140@nixpkgs.nixlore.dev>
In-Reply-To: <132610@nixpkgs.nixlore.dev>
References: <132610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132610#issuecomment-893109140
X-GitHub-Login: peppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The check your have bypassed is currently intended to avoid compatibility issues primarily. Because you have set it to a constant, old clients could connect to incompatible server components.
- The hash you used was outdated, causing reports to our end of things not working.

If changes cannot be made to use the app image then I would request delisting of the package for the time being, thanks.
