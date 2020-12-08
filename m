From: "edbentley" <edbentley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiowaveform: init at 1.4.2
Date: Tue, 08 Dec 2020 20:04:08 +0000
Message-ID: <101947.c740949540@nixpkgs.nixlore.dev>
In-Reply-To: <101947@nixpkgs.nixlore.dev>
References: <101947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101947#issuecomment-740949540
X-GitHub-Login: edbentley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, reproduced locally now. So the failing test is the error message should say `"File contains data in an unknown format"` but instead says `"Format not recognised"`...

I'm not sure where that error originates from but I don't see it mentioned in the codebase, so perhaps a dependency. I'm not an original contributor to [audiowaveform](https://github.com/bbc/audiowaveform) so I wouldn't know where to start on correcting this test. If the tests can be disabled I can progress, otherwise I think this is as far as I can reasonably get here on my own.
