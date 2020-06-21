From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Sun, 21 Jun 2020 08:30:05 +0000
Message-ID: <91046.c647097234@nixpkgs.nixlore.dev>
In-Reply-To: <91046@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#issuecomment-647097234
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the script to remove the state on startup instead of doing that during the test teardown.

@danielfullmer you're absolutely right. I took care of doing that during the test startup and not during the machine startup.

I updated the doc accordingly to this behaviors change.
