From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Sun, 17 Oct 2021 17:22:01 +0000
Message-ID: <141298.c945162564@nixpkgs.nixlore.dev>
In-Reply-To: <141298@nixpkgs.nixlore.dev>
References: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298#issuecomment-945162564
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be solved by #108224, which has been pending for a while now, sorry about that. I'm not finding myself having a lot of free time nowadays, so I'd appreciate if someone could contact upstream to propose hardening the systemd service. @seandheath could you test if #108224 works for you ? We can probably merge it in the meantime if it works. I will also accept a PR removing some hardening options altogether, if you feel it'd be best without it.
