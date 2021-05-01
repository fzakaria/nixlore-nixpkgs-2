From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: init at 0.5.1
Date: Sat, 01 May 2021 22:26:12 +0000
Message-ID: <121422.c830703141@nixpkgs.nixlore.dev>
In-Reply-To: <121422@nixpkgs.nixlore.dev>
References: <121422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121422#issuecomment-830703141
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the description of the checkboxes is not visible when the window is in focus.

![Screenshot from 2021-05-01 23-43-46](https://user-images.githubusercontent.com/91113/116795860-47d91900-aad8-11eb-9061-53668e5a0a15.png)

When i select a different window, it looks like this:

![Screenshot from 2021-05-01 23-43-57](https://user-images.githubusercontent.com/91113/116795864-5aebe900-aad8-11eb-8e75-e7eb5a8848d4.png)

After i installed it, it looks again different. Maybe the nixpkgs-review shell causes some issues.

![Screenshot from 2021-05-02 00-53-02](https://user-images.githubusercontent.com/91113/116796947-e10c2d80-aae0-11eb-929c-a6f4a3c3dc7b.png)

The UI looks squashed, but i can't resize the window.

I use Pantheon desktop. Is it different for you?

---

Should i be able to click the red button next to "Missing all dependencies"? I can, but nothing happens. I would expect to get a list of the missing dependencies.

---

When i click "RUN", glxgears and a spinning cube opens. The effects are not applied. That might be expected at this point.

![Screenshot from 2021-05-01 23-56-06](https://user-images.githubusercontent.com/91113/116795949-ec5b5b00-aad8-11eb-9525-a82c0c41aebb.png)

---

When i globally enable mangohud, close the program and open it again, it's not enabled anymore.

---

It works to create a configuration for mangohud and save it. It is then used.
