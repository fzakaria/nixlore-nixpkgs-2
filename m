From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: switch to ffmpeg_5
Date: Mon, 07 Feb 2022 21:32:58 +0000
Message-ID: <156705.c1031947961@nixpkgs.nixlore.dev>
In-Reply-To: <156705@nixpkgs.nixlore.dev>
References: <156705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156705#issuecomment-1031947961
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I partially reverted this in 4861bef3c1c4b31dd0549b5c9d59ee6e8a4e05df

In the future, packages which link against ffmpeg should probably be pinned to a major version. It doesn't make sense having broken builds when wanting to increment ffmpeg
