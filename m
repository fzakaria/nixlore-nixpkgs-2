From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: init at 0.12.0
Date: Sat, 22 Apr 2023 13:26:50 +0000
Message-ID: <214428.c1518657478@nixpkgs.nixlore.dev>
In-Reply-To: <214428@nixpkgs.nixlore.dev>
References: <214428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214428#issuecomment-1518657478
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an initial version for the nginx config. The tests can now run frigate, and it fails to find the camera, that doesn't exist. Would be cool if we could find something to mock the rtmp stream, if anyone knows anything in that field.
