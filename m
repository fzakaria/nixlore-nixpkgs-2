From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deselect specific test case in specific file using pytestCheckHook
Date: Thu, 08 Apr 2021 01:19:29 +0000
Message-ID: <118770.c815377206@nixpkgs.nixlore.dev>
In-Reply-To: <118770@nixpkgs.nixlore.dev>
References: <118770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118770#issuecomment-815377206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a need for this option outside of home-assistant? I can't remember seeing deselect anywhere in nixpkgs yet and right now we would just disable all tests with that name ignoring the extra ones.

Can deselect take other arguments which we would want to use? If not 
I think we could add it to disabledTests to reduce the extra variables you can possibly define. It should be easy to detect of we can use new test with regex compare. ``[[ $var =~ :: ]]``
