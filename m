From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: sensible test timeouts
Date: Fri, 19 May 2023 07:36:32 +0000
Message-ID: <216658.c1554170128@nixpkgs.nixlore.dev>
In-Reply-To: <216658@nixpkgs.nixlore.dev>
References: <216658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216658#issuecomment-1554170128
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"combined": the times of individual steps don't get summed.  But apparently the job's limit does get applied on each step individually.  That's if the step runs "because of that job" instead of waiting/caching it from another job.
