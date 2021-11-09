From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Tue, 09 Nov 2021 19:37:58 +0000
Message-ID: <144772.c964473415@nixpkgs.nixlore.dev>
In-Reply-To: <144772@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#issuecomment-964473415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 is the last commit a common practice? or how to solve this?

I am not sure, buildUseFHSUserEnv should only be used if there is no easier way to achieve the goal.
