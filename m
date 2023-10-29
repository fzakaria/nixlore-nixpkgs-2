From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sun, 29 Oct 2023 22:20:37 +0000
Message-ID: <230380.c1784245399@nixpkgs.nixlore.dev>
In-Reply-To: <230380@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#issuecomment-1784245399
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the unfortunate interface design choice is that serialPort may be null, which will trigger the assertion instead of the standard error, that a required option is not set.

> Ideally the mock driver wouldn't be a user-facing option in the first place, and could be configured in the test using extraFlags. That option is also something a regular user could benefit from.

I guess that could work, the tests, or anyone actually wanting to use the mock driver (probably nobody I guess!), would have to pass a dummy value for `serialPort` which wouldn't be used, I suppose. I'll try to implement it this way.
