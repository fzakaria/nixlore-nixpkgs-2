From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Thu, 28 Sep 2023 21:59:47 +0000
Message-ID: <244803.c1740058326@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1740058326
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oddlama Are you still working on this? I'm interested in using thins on Nixos

Yes of course, I'll keep updating this from time to time.
Due to the protobuf 3->4 complications I wanted to let the ecosystem settle a bit before continuing. I will push an update in the next days.

I'm mostly requiring feedback on the module ergonomics at this stage. To get this out of draft stage though we'll have to wait a bit longer since there will be some significant changes to immich (possibly typesense -> pgvector) that I would like to await before pulling this into master. And since there are no comprehensive e2e tests in immich yet, I'm still not sure whether I might have missed a runtime dependency (Possibly ffmpeg and recoding stuff, hardware acceleration, ...).
