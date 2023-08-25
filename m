From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: mesa on darwin
Date: Fri, 25 Aug 2023 12:22:18 +0000
Message-ID: <233265.c1693272729@nixpkgs.nixlore.dev>
In-Reply-To: <233265@nixpkgs.nixlore.dev>
References: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265#issuecomment-1693272729
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the above, though I’d like to see libGL provide OpenGL.framework instead of using Mesa at all on Darwin. I doubt anything that supports Darwin is going to try to use OpenGL ES there since it’s never been supported.
