From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 05 Nov 2020 17:23:34 +0000
Message-ID: <102613.c722520686@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-722520686
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's unfortunately not possible, because there are still legitimate cases for using `propagatedBuildInputs`

I'm not saying breaking it, I'm just saying emit a `trace.warn` and continue the old behavior until people are aware of it. Maybe after the next release, then remove it. Not a lot of people have the "luxury" of watching nixpkgs super closely.
