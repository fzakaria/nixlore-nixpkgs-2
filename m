From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Thu, 23 Sep 2021 20:30:19 +0000
Message-ID: <118650.c926131365@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-926131365
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin It seems your fix is enough for plasmashell (notifications, this issue), but this mismatch between appIds caused by the wrappers seems likely to cause issues with any other wrapped GUI app on plasma wayland. Would there be a generic fix to ensure any wrapped app keeps its correct `app_id`?
