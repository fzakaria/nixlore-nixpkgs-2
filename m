From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: leo-editor missing run time dependency
Date: Fri, 24 Nov 2023 19:24:03 +0000
Message-ID: <89534.c1826017679@nixpkgs.nixlore.dev>
In-Reply-To: <89534@nixpkgs.nixlore.dev>
References: <89534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89534#issuecomment-1826017679
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patka-123 It most likely a silent failure as it's still listed as a setup.py dependency for the livecode.py plugin and it's wrapped in a try..except...:
https://github.com/leo-editor/leo-editor/commit/c45e2d97a03e8a884d2e2e7519449e8f3f94d2cb
https://github.com/leo-editor/leo-editor/blob/devel/setup.py#L43
https://github.com/leo-editor/leo-editor/blob/devel/leo/plugins/livecode.py#L17
https://github.com/leo-editor/leo-editor/blob/devel/leo/plugins/livecode.py#L39C1-L40C71

mind you, I don't use leo.
