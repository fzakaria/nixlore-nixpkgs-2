From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovimUtils.makeNeovimConfig: add pathDependencies
Date: Wed, 28 Dec 2022 23:52:01 +0000
Message-ID: <208029.c1366986361@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029#issuecomment-1366986361
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this could become confusing very fast

could you elaborate?

> Furthermore the nvim-teal-maker seems to work here so why is the change needed?

This change is not needed, but I do think it is nice to not have to patch things as it is hard to maintain, and generated packages like vim plugins are usually not given the most thorough reviews and tests

> Another issue that could be solved by this MR approach and for which we dont have a solution at the moment is https://github.com/NixOS/nixpkgs/issues/172538

I do like the idea of #172538, but I don't think it solves the exact problem this one solves. not all plugins provide options that allow you to specify path to binaries with configuration, and nvim-teal-maker is an example of that
