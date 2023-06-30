From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: 17.4.3 -> 18.1.4
Date: Fri, 30 Jun 2023 11:58:06 +0000
Message-ID: <240549.r1507059679@nixpkgs.nixlore.dev>
In-Reply-To: <240549@nixpkgs.nixlore.dev>
References: <240549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240549#pullrequestreview-1507059679
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good

Builds, runs

AMD GPU with OpenCL detected

![Screenshot from 2023-06-30 13-41-47](https://github.com/NixOS/nixpkgs/assets/91113/a6f4b339-b311-47fb-9d5b-2e0114c0517d)

Can someone test a Nvidia GPU with CUDA?

No issue found with function

Tested:

- Create a new project
- Load existing projects
- Playback project timeline
- Cut video
- Apply color correction
- Apply effects
- Apply transition
- Render projects

Thanks for your efforts! :sparkles:

Reviewed-by: davidak <davidak@users.noreply.github.com>
