From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spyder IDE doesn't start
Date: Sun, 01 Jan 2023 21:57:42 +0000
Message-ID: <208567.c1368544468@nixpkgs.nixlore.dev>
In-Reply-To: <208567@nixpkgs.nixlore.dev>
References: <208567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208567#issuecomment-1368544468
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if something clears PYTHONPATH between the wrapper setting it up and spyder importing `zmq`. Because if you look at the `spyder` wrapper script, it does add pyzmq to the search path.
