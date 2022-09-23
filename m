From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux: init at 0.15.0
Date: Fri, 23 Sep 2022 15:41:21 +0000
Message-ID: <192616.r1118680932@nixpkgs.nixlore.dev>
In-Reply-To: <192616@nixpkgs.nixlore.dev>
References: <192616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192616#pullrequestreview-1118680932
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry that I missed this in my first review. `ffmpeg` being in `buildInputs` doesn't work as a runtime dependencies and needs to be added to `PATH` with a wrapper
