From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridtracker: init at 1.22.1226
Date: Mon, 02 Jan 2023 16:29:38 +0000
Message-ID: <205172.r1233890458@nixpkgs.nixlore.dev>
In-Reply-To: <205172@nixpkgs.nixlore.dev>
References: <205172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205172#pullrequestreview-1233890458
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some suggestions for fixing the `meta.homepage` as well as getting rid of the intermediate `usr` directory in the output that prevents things like `man` and application icons from working correctly. After this change,  you'll should see the GridTracker icon in the GNOME or other desktop manager's application list when installed.
