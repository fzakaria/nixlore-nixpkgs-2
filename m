From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Wed, 29 Mar 2023 17:23:32 +0000
Message-ID: <222717.c1489008694@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1489008694
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode  I think you explained it well, thanks, and I won't dive in too much further here. Some specific questions for this issue:
- What further updates to bootstrap-tools would help along experimentation in those areas, and which are not yet on `master`?
  - I understand the `pbzx` stuff is already in, and it just needs an upload?
  - Are updates to Clang or the SDK components we package inside bootstrap-tools helpful in any way? (Not sure what the minimum Clang is to bootstrap a 13.0 SDK stdenv, for example. But maybe we simply don't know yet.)
- Is there any benefit to doing this within the 23.05 release window?
