From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.3.5 -> 21.3.6
Date: Mon, 21 Feb 2022 20:07:21 +0000
Message-ID: <160494.c1047195171@nixpkgs.nixlore.dev>
In-Reply-To: <160494@nixpkgs.nixlore.dev>
References: <160494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160494#issuecomment-1047195171
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thank you for the reply. My question was why it's a problem to merge this into `staging-next` instead of `staging`. That part isn't clear to me yet. From the workflow (that part I do know based on the manual and [RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md)) it should be no problem (it'll automatically land in `staging` and also manually in `master` after the next `staging-next -> master` PR). So my assumption was that staging is preferred if there's no `staging-next` PR yet as merging it would cause 1001-2500 rebuilds after the next `staging-next` evaluation but all of them will likely have to be repeated for the next `staging-next` PR as `staging` will get merged into `staging-next`. Is that the reason or am I missing something else?
