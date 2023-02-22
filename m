From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 14.21.1 -> 14.21.2, 16.18.1 -> 16.19.0, 18.12.1 -> 18.13.0, 19.2.0 -> 19.4.0
Date: Wed, 22 Feb 2023 10:07:16 +0000
Message-ID: <209766.c1439744354@nixpkgs.nixlore.dev>
In-Reply-To: <209766@nixpkgs.nixlore.dev>
References: <209766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209766#issuecomment-1439744354
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I suggested to send it to `staging-next` because Node v19.3.0 updated npm to 9.2.0, and `staging-next` had `npmPatches` which were backports of npm 9. 
If this PR landed to master first, it would break `nodejs-19_x` when `staging-next` is merged since it merges cleanly, even though `npmPatches` were conflicting.
