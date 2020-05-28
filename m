From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa-demos is packaged "twice"
Date: Thu, 28 May 2020 16:21:24 +0000
Message-ID: <89109.c635451455@nixpkgs.nixlore.dev>
In-Reply-To: <89109@nixpkgs.nixlore.dev>
References: <89109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89109#issuecomment-635451455
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah - glxinfo is only glxinfo, while mesa-demos has everything in mesa-demos. It might be okay to just remove glxinfo and replace it with mesa-demos now though. Unsure how much bigger mesa-demos is compared to glxinfo.
