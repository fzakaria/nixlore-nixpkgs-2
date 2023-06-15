From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android SDK Tools broken: Cannot locate latest build tools
Date: Thu, 15 Jun 2023 17:05:25 +0000
Message-ID: <237721.c1593438399@nixpkgs.nixlore.dev>
In-Reply-To: <237721@nixpkgs.nixlore.dev>
References: <237721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237721#issuecomment-1593438399
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, we cannot remove the `tools` because the standard Android SDK keeps installing it, so we have to follow their steps, unless it's not the case anymore :D
Regarding the fix, it doesn't look like it's adding any value, because of the reasons we mentioned above. If I had infinite time I would spend some of it to solve this interesting problem, but unfortunately I don't, but if someone solves it, I would be happy :)
